From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Wed, 14 Aug 2019 16:09:47 +0000
Message-ID: <65041.c521312271@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-521312271
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still working on this, slowly, in pytorch-world and am updating the above build matrix to cut down on github notifications -- I'll make a final commit and message eventually. I am also going to set `platforms = with lib.platforms; [linux] ++ lib.optionals (!cudaSupport) [darwin];` unless there are any objections.
