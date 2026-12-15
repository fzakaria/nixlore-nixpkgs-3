From: "chipshort" <chipshort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: enable MUSE_MODULE_NETWORK_WEBSOCKET
Date: Tue, 15 Dec 2026 21:19:53 +0000
Message-ID: <602260.c7750190539@nixpkgs.nixlore.dev>
In-Reply-To: <602260@nixpkgs.nixlore.dev>
References: <602260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602260#issuecomment-7750190539
X-GitHub-Login: chipshort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still too long. The commit message should consist of a title and a `Assisted-by` closure. The PR description too is still way too long.

I don't understand why the PR description is supposedly too long. It follows the PR template from this repo with a single sentence description + AI disclosure.
Since you asked me to, I've reduced it to the minimum anyway.

Regarding the commit message: What you're asking is explicitly the opposite of what is written in the [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#writing-good-commit-messages). It explicitly asks for:

> It's important to include relevant information in the commit message, so others can later understand why a change was made. While this potentially can be understood by reading code, PR discussion or upstream changes, doing so often requires a lot of work.

It also says nothing like "commit message should consist of a title and a `Assisted-by` closure", so I recommend adjusting the documentation to avoid back and forth like this in the future.
Anyway, since you asked for it, I've removed the reasoning from the commit message.

Feel free to edit it yourself if you prefer it differently.
