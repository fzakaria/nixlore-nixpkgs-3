From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] kmail: init at 17.04.0
Date: Thu, 06 Apr 2017 21:00:17 +0000
Message-ID: <20576.c292318598@nixpkgs.nixlore.dev>
In-Reply-To: <20576@nixpkgs.nixlore.dev>
References: <20576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20576#issuecomment-292318598
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

messagelib in applications 16.12.3 still requires WebKitWidgets

https://cgit.kde.org/messagelib.git/tree/CMakeLists.txt?h=v16.12.3

This requirement is gone in v17.03.80.
