From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] VimPlugins: update redirected repos
Date: Tue, 24 Mar 2020 23:45:56 +0000
Message-ID: <83119.c603562061@nixpkgs.nixlore.dev>
In-Reply-To: <83119@nixpkgs.nixlore.dev>
References: <83119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83119#issuecomment-603562061
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you commit to making those changes in a separate PR? Otherwise I fear that it'll never get done and we end up with an update process that is slightly worse than it is now (since it requires manual intervention). The result is better, but the process is more cumbersome.

I was planning on working on it but I wouldn't say I'm committed.

I'm not sure how this update process is any worse or more cumbersome -- the manual intervention it suggests is only to do something that wasn't done at all before. If you don't do the manual intervention you'll either not commit the changes to `vim-plugin-names` and it will be the same as before, or you will commit them and they'll be updated eventually though it might escape notice.
