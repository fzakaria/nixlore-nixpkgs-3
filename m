From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium-vaapi: init
Date: Sun, 12 Apr 2020 18:12:02 +0000
Message-ID: <85076.c612655156@nixpkgs.nixlore.dev>
In-Reply-To: <85076@nixpkgs.nixlore.dev>
References: <85076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85076#issuecomment-612655156
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hyperfekt how I see video acceleration disabled in config by default. I think we can just enable VA-API by default, and manually enable video acceleration in `chrome://flags`.

Waiting for other opinions.
