From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/supplicant: Don't *stop* supplicant on machine resume. Fixes #51582
Date: Sun, 22 Mar 2020 08:55:23 +0000
Message-ID: <83000.c602167329@nixpkgs.nixlore.dev>
In-Reply-To: <83000@nixpkgs.nixlore.dev>
References: <83000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83000#issuecomment-602167329
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this mean that `post-resume.target` is heavily broken in NixOS and there should be an issue about that referenced here?

(I don't use systemd on any machines capable of suspend/resume, so I honestly have no idea)
