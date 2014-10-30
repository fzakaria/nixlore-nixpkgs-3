From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_cli does not work out of the box with live CDs
Date: Thu, 30 Oct 2014 20:56:18 +0000
Message-ID: <1204.c61168083@nixpkgs.nixlore.dev>
In-Reply-To: <1204@nixpkgs.nixlore.dev>
References: <1204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1204#issuecomment-61168083
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand you. On my installation, running `wpa_cli` just works out of the box, so it should be easily done the same on the live iso. I suppose it's done by me having this in `/etc/wpa_supplicant.conf`:

```
ctrl_interface=/var/run/wpa_supplicant
ctrl_interface_group=wheel
```

Therefore, generating such a file on the live iso should solve the problem, shouldn't it?
