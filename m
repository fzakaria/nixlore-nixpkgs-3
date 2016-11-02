From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] qutebrowser: fix wrapper
Date: Wed, 02 Nov 2016 15:49:39 +0000
Message-ID: <20095.c257906518@nixpkgs.nixlore.dev>
In-Reply-To: <20095@nixpkgs.nixlore.dev>
References: <20095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20095#issuecomment-257906518
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Order of wrappers for me is:
1. `qutebrowser`;
2. `.qutebrowser-noqtpath`;
3. `.qutebrowser-wrapped`;
4. `.qutebrowser-wrapped-wrapped`.
