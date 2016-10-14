From: "dipinhora" <dipinhora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: enable credential-osxkeychain for darwin
Date: Fri, 14 Oct 2016 13:28:17 +0000
Message-ID: <19459.c253798766@nixpkgs.nixlore.dev>
In-Reply-To: <19459@nixpkgs.nixlore.dev>
References: <19459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19459#issuecomment-253798766
X-GitHub-Login: dipinhora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gnidorah It's enabled by default mainly because that's what Apple/Brew do and it is likely what the average user on OS X would expect. See: https://github.com/Homebrew/homebrew-core/blob/7dfe465b7cb48be58bedc4349a5357953a53133e/Formula/git.rb#L151-L157

However, if we want to disable it by default, I can make that change.
