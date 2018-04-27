From: "lozuwa" <lozuwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: production.py setting not migrating nor collectstatic files properly & OSError: [Errno 30] Read-only file system
Date: Fri, 27 Apr 2018 04:28:13 +0000
Message-ID: <38926.c384860598@nixpkgs.nixlore.dev>
In-Reply-To: <38926@nixpkgs.nixlore.dev>
References: <38926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38926#issuecomment-384860598
X-GitHub-Login: lozuwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change STATIC_URL = '/static/' to STATIC_URL = 'static/'
