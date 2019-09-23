From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trojita: 0.7 -> 0.7.20190618
Date: Mon, 23 Sep 2019 07:02:18 +0000
Message-ID: <68540.rc326968664@nixpkgs.nixlore.dev>
In-Reply-To: <68540.patch.a3e2ab12dbef@nixpkgs.nixlore.dev>
References: <68540@nixpkgs.nixlore.dev> <68540.patch.a3e2ab12dbef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68540#discussion_r326968664
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/trojita/default.nix b/pkgs/applications/networking/mailreaders/trojita/default.nix
> @@ -1,37 +1,50 @@
> [...]
> -  version = "0.7";
> +  version = "0.7.20190618";
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/trojita/trojita/${pname}-${version}.tar.xz";
> -    sha256 = "1n9n07md23ny6asyw0xpih37vlwzp7vawbkprl7a1bqwfa0si3g0";
> +  src = fetchgit {
> +    url = "git://anongit.kde.org/trojita.git";

```suggestion
    url = "https://anongit.kde.org/trojita.git";
```
