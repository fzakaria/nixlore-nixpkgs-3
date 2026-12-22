From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimmory: put kepubify and ffprobe on PATH
Date: Tue, 22 Dec 2026 20:07:01 +0000
Message-ID: <606093.c7965871524@nixpkgs.nixlore.dev>
In-Reply-To: <606093@nixpkgs.nixlore.dev>
References: <606093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606093#issuecomment-7965871524
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do they even need to be in `buildInputs` ? Do we even need them in the wrapper, or should they just be added to the nixos service's path?
