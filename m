From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Darwin GSettings support
Date: Sun, 20 Jan 2019 16:41:50 +0000
Message-ID: <54007.c455881712@nixpkgs.nixlore.dev>
In-Reply-To: <54007@nixpkgs.nixlore.dev>
References: <54007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54007#issuecomment-455881712
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any other dconf uses we need to get rid of? We can also make dconf an optional propagated input of glib to reduce duplication.
