From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxPython_4_0 is not built for darwin
Date: Tue, 05 May 2020 16:46:56 +0000
Message-ID: <86040.c624170294@nixpkgs.nixlore.dev>
In-Reply-To: <86040@nixpkgs.nixlore.dev>
References: <86040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86040#issuecomment-624170294
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthuszagh  please use
```
<details>
<summary> save the scroll wheels </summary>

dump code block here
</details>
```
your failure seems the same as  #86609
which i closed because it's fixed in the `staging` branch by #86318
and i can confirm `nix-build -A python3Packages.wxPython_4_0` at least starts building there (it's still going...)
i'm not sure when this fix will get to `master`...
