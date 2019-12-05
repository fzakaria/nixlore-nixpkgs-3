From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5.full package not installable on macOS due to dependency on bluez by qtconnectivity
Date: Thu, 05 Dec 2019 13:58:29 +0000
Message-ID: <55892.c562139743@nixpkgs.nixlore.dev>
In-Reply-To: <55892@nixpkgs.nixlore.dev>
References: <55892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55892#issuecomment-562139743
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue, as described here, was resolved. However, `qtwebkit` and `qtwebengine` are broken, so `qt5.full` remains unavailable on darwin.
