From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] powerline-rs: fix stuff
Date: Sun, 06 May 2018 16:54:03 +0000
Message-ID: <40033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40033
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really sorry about messing up `buildInputs`/`propagatedBuildInputs`.
I was under the impression that build was builtime and propagated was runtime.

Although, this PR isn't completely useless!
I added bash & fish completion as a bonus :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40033
base-commit: 716d877d0f8449f66ef7824460823711fb653aa7
