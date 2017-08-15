From: "casey" <casey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.mpd: allow configuring playlist directory
Date: Tue, 15 Aug 2017 05:45:35 +0000
Message-ID: <28252.c322382434@nixpkgs.nixlore.dev>
In-Reply-To: <28252@nixpkgs.nixlore.dev>
References: <28252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28252#issuecomment-322382434
X-GitHub-Login: casey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz I think that the path type is okay, see @joachifm's comment.

I'm not sure I understand the `defaultText` issue though, although I'm happy to fix it. Should every option have a `defaultText` value, or just the text options?
