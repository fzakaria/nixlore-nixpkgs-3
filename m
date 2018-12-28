From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala_0_38, vala_0_40, vala_0_42: add configuration to disable graphviz (to reduce closure size)
Date: Fri, 28 Dec 2018 07:32:26 +0000
Message-ID: <53000.c450308005@nixpkgs.nixlore.dev>
In-Reply-To: <53000@nixpkgs.nixlore.dev>
References: <53000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53000#issuecomment-450308005
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar - Following the chain of bug links, I found [this](https://gitlab.gnome.org/GNOME/vala/issues/596), which doesn't really solve the problem; they added support for disabling the build of `valadoc` entirely, but not building without graphviz. It looks like someone (@albfan ?) asked about using valadoc without graphviz, but there has been no reply yet.
