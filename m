From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minetest: update to 5.1.0 and build on Darwin
Date: Sun, 26 Jan 2020 01:14:05 +0000
Message-ID: <77967.c578459042@nixpkgs.nixlore.dev>
In-Reply-To: <77967@nixpkgs.nixlore.dev>
References: <77967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77967#issuecomment-578459042
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually we put the macOS versions into the same file, to avoid duplication (and use conditionals inside the file). Is this not an option here?
