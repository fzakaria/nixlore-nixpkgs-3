From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mattermost: 4.8.0 -> 4.9.1
Date: Wed, 02 May 2018 18:26:37 +0000
Message-ID: <39876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39876
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They changed the location of the main command, and it looks like you can build it directly from the top-level, so that simplifies things. Also, they changed how versions are displayed, so we don't need to pass the version number anymore. Unfortunately, it looks like I had to add back in the thing setting the interpreter of the output binary. I haven't had the time to track down why that is necessary again, maybe @mic92 would know.

- [x] built on NixOS
- [x] tested NixOS service

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39876
base-commit: 5db2de0ea8cf69b0d7bcfb7c5ceb85fb465135ed
