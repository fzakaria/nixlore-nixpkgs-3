From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Kdepim 16.08
Date: Sun, 20 Nov 2016 10:03:06 +0000
Message-ID: <20531.c261769096@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531#issuecomment-261769096
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running https://github.com/vandenoever/nixpkgs/commit/0cc770897871866e29b28b7d27d598f883fd1228 on a clean KDE desktop causes KMail to crash immediately. This is caused by qtwebengine which cannot be started properly.
