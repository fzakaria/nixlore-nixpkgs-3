From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 19:25:12 +0000
Message-ID: <55413.c485940883@nixpkgs.nixlore.dev>
In-Reply-To: <55413@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#issuecomment-485940883
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have made the changes you requested (except for the apply code, not sure how to improve upon it). Instead of splitting it up in 3 commits, I think it better to have both packages in one commit, since they might be 2 packages, but that is just structural, I consider `bitwarden_rs-vault` part of `bitwarden_rs`. So I will make it 2 commits if that's OK, if not, let me know then I will still split it in 3.
