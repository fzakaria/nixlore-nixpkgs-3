From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support AMD Radeon RX 480 Polaris
Date: Thu, 25 Aug 2016 17:44:20 +0000
Message-ID: <17991.c242478125@nixpkgs.nixlore.dev>
In-Reply-To: <17991@nixpkgs.nixlore.dev>
References: <17991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17991#issuecomment-242478125
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`DRM_AMDGPU_CIK` is only for the cards before polaris, IIRC.  I'm not sure whether to enable it by default.  Debian for example only enables `DRM_AMD_POWERPLAY`, but not `DRM_AMDGPU_CIK`.
