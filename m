From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jira: fix build
Date: Sun, 03 Jun 2018 19:35:17 +0000
Message-ID: <41419.c394185627@nixpkgs.nixlore.dev>
In-Reply-To: <41419@nixpkgs.nixlore.dev>
References: <41419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41419#issuecomment-394185627
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji you were right, it's indeed possible to drop `sphinx` from the runtime dependency list what needed a minor patch in `setup.py`.
Unforunately I couldn't activate the test sutie, it heavily relies on connections to foreign JIRA servers which would be severly impure, therefore I'd tend to avoid the test suite for now :)
