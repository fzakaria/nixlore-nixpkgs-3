From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadbeef/plugins: add the waveform seekbar plugin
Date: Fri, 21 Dec 2018 12:29:50 +0000
Message-ID: <52617.rc243568900@nixpkgs.nixlore.dev>
In-Reply-To: <52617.patch.b5ce05d507fc@nixpkgs.nixlore.dev>
References: <52617@nixpkgs.nixlore.dev> <52617.patch.b5ce05d507fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52617#discussion_r243568900
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/plugins/waveform.nix b/pkgs/applications/audio/deadbeef/plugins/waveform.nix
> @@ -0,0 +1,35 @@
> [...]
> +  name = "deadbeef-waveform-seekbar-gtk3-plugin-${version}";
> +  version = "0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "cboxdoerfer";
> +    repo = "ddb_waveform_seekbar";
> +    rev = "v${version}";
> +#    sha256 = "1v1schvnps7ypjqgcbqi74a45w8r2gbhrawz7filym22h1qr9wn0";

the checksum is required.

```suggestion
    sha256 = "1v1schvnps7ypjqgcbqi74a45w8r2gbhrawz7filym22h1qr9wn0";
```
