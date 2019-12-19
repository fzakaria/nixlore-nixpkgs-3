From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thunderbird: It's branded as thunderbird daily, although it's a release version
Date: Thu, 19 Dec 2019 00:36:51 +0000
Message-ID: <75904.c567275867@nixpkgs.nixlore.dev>
In-Reply-To: <75904@nixpkgs.nixlore.dev>
References: <75904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75904#issuecomment-567275867
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be required by the Mozilla trademark guidelines.

https://github.com/NixOS/nixpkgs/blob/ad7c7cfe7a6873e17078478a845168ebefb4aa17/pkgs/applications/networking/mailreaders/thunderbird/default.nix#L63-L68

If you want the official branding, you can either recompile `thunderbird` with `enableOfficialBranding`, or install `thunderbird-bin`.

It’s possible we could ask for an exemption here like we did for Firefox (#31843).
