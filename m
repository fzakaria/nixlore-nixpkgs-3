From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to properly setup a shared (home) printer?
Date: Thu, 17 Mar 2016 19:53:10 +0000
Message-ID: <13901.c198056297@nixpkgs.nixlore.dev>
In-Reply-To: <13901@nixpkgs.nixlore.dev>
References: <13901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13901#issuecomment-198056297
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Do you mean somethin like

```
lpinfo -v
```

to get the printer address, and

```
lpadmin -p Brother_HL-2030_series -E -v usb://Brother/HL-2030%20series?serial=L7J236015 -P /path/to/Brother-HL-2030-hl1250.ppd 
```

to configure the printer with custom PPD?
