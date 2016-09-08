From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipse-rustdt: init at 0.6.2-master-160728
Date: Thu, 08 Sep 2016 16:43:25 +0000
Message-ID: <18427.c245660513@nixpkgs.nixlore.dev>
In-Reply-To: <18427@nixpkgs.nixlore.dev>
References: <18427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18427#issuecomment-245660513
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @bjornfor. The `eclipseWithPlugins` is intended for use inside the user configuration, not in Nixpkgs.

@ppickfor, I'm happy you find `eclipseWithPlugins` useful but it is best to keep it in your `~/.nixpkgs/config.nix` file.

I'll close the PR, if you strongly disagree then comment and reopen.
