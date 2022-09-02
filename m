From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: rebuild does not change adminpass
Date: Fri, 02 Sep 2022 20:21:59 +0000
Message-ID: <84256.c1235867834@nixpkgs.nixlore.dev>
In-Reply-To: <84256@nixpkgs.nixlore.dev>
References: <84256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84256#issuecomment-1235867834
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the current implementation is a initial password, the option name wrongly indicates that the password updates
ideally the option would be renamed to include the initial + docs would be added to use the occ command for imperative fixes
