From: "Denommus" <Denommus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Most alternative gem servers actually use /gems/<gem>-<version>.gem
Date: Mon, 04 Jan 2016 23:00:00 +0000
Message-ID: <12149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12149
X-GitHub-Login: Denommus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Servers like https://rails-assets.org use /gems URIs, instead of /downloads URIs.
/downloads may gives 404 errors in servers that aren't https://rubygems.org

At the same time, https://rubygems.org also accepts the /gems URI.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12149
base-commit: a8217711ce0289c653506e852a065c8190781cc9
