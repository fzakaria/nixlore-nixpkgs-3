From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcamoid: init at 8.7.1
Date: Fri, 15 May 2020 10:56:12 +0000
Message-ID: <86261.rc425724228@nixpkgs.nixlore.dev>
In-Reply-To: <86261.patch.f3050a68318a@nixpkgs.nixlore.dev>
References: <86261@nixpkgs.nixlore.dev> <86261.patch.f3050a68318a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86261#discussion_r425724228
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/webcamoid/default.nix b/pkgs/applications/video/webcamoid/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, v4l-utils }:
> +mkDerivation rec {
> +  pname = "webcamoid";
> +  version = "8.7.1";
> +
> +  src = fetchFromGitHub {
> +    sha256 = "1d8g7mq0wf0ycds87xpdhr3zkljgjmb94n3ak9kkxj2fqp9242d2";
> +    rev = "${version}";

Quotes aren't required here.
