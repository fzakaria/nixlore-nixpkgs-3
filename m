From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] RFC: Style and shellchecks
Date: Sun, 28 Feb 2016 13:45:33 +0000
Message-ID: <13542.c189874902@nixpkgs.nixlore.dev>
In-Reply-To: <13542@nixpkgs.nixlore.dev>
References: <13542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13542#issuecomment-189874902
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Use `[[ ]]` over the POSIX `[ ]` or test syntax. Mainly because it's smarter in regards to escaping and less likely to mis-use.

IMHO `[[ ]]` is not better - you need to learn _totally_ new quoting rules for that, e.g.
d844a1002f083d81084203f8f3431421a0fc1698
