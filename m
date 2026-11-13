From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gunicorn: 26.2.2 -> 27.0.1
Date: Fri, 13 Nov 2026 23:21:28 +0000
Message-ID: <578075.c6867417622@nixpkgs.nixlore.dev>
In-Reply-To: <578075@nixpkgs.nixlore.dev>
References: <578075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578075#issuecomment-6867417622
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113232128.gMWdazpzYkmr9hTuot8BYyHCBjZAX07GSLDkUaF77R4@z>

The `fast` extra still needs `gunicorn-h1c` packaged. Since nobody depends on that yet, I'll leave it out of the update.
