From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postfix policyd-spf issuing traceback on incoming mail, mails being falsely rejected
Date: Mon, 04 Nov 2019 19:36:30 +0000
Message-ID: <72791.c549513042@nixpkgs.nixlore.dev>
In-Reply-To: <72791@nixpkgs.nixlore.dev>
References: <72791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72791#issuecomment-549513042
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bug introduced with pyspf 2.0.13, and it will be fixed in 2.0.14.
https://github.com/sdgathman/pyspf/issues/17
