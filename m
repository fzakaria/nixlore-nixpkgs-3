From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsaequal: init at 0.6
Date: Mon, 09 Mar 2020 15:06:29 +0000
Message-ID: <82003.rc389751620@nixpkgs.nixlore.dev>
In-Reply-To: <82003.rc389605951@nixpkgs.nixlore.dev>
References: <82003@nixpkgs.nixlore.dev> <82003.rc389605951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82003#discussion_r389751620
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/alsaequal/alsaequal.1 b/pkgs/tools/audio/alsaequal/alsaequal.1
> @@ -0,0 +1,146 @@
> +.TH ALSAEQUAL 1

Well if it's not specific to NixOS then it should be provided by upstream from a brief read it's seem to be available in their website. If I'm wrong, maybe try suggest it to them... As for the NixOS specific stuff, that should definitely go to the Pacakges' notes.
