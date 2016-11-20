From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtwebengine: hardcode paths
Date: Sun, 20 Nov 2016 18:13:58 +0000
Message-ID: <20569.c261794483@nixpkgs.nixlore.dev>
In-Reply-To: <20569@nixpkgs.nixlore.dev>
References: <20569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20569#issuecomment-261794483
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I've tested a few programs that use QtWebEngine. Before this patch, they did not find QtWebEngineProcess nor the resources that it needs. With this patch they do find these files.

However, there are more issues remaining, since even when the files are found these applications do not work.
