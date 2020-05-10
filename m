From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages set updates
Date: Sun, 10 May 2020 19:07:04 +0000
Message-ID: <87361.c626374142@nixpkgs.nixlore.dev>
In-Reply-To: <87361@nixpkgs.nixlore.dev>
References: <87361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87361#issuecomment-626374142
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased on top of staging. Removed eve, flask_wtf, pyroute2 bumps, as they were already present on staging with 32bit encoded hashes.

Unfortunately this created a lot of work for the hydra evaluator. Wish my 128 core server wasn't defunct due to a motherboard I had to RMA
