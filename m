From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_14: init at 1.14 and switch to it
Date: Wed, 26 Feb 2020 15:53:44 +0000
Message-ID: <81071.c591498486@nixpkgs.nixlore.dev>
In-Reply-To: <81071@nixpkgs.nixlore.dev>
References: <81071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81071#issuecomment-591498486
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvolosatovs I think it's okay. The patch applies successfully anyway. There are whitespaces in the patch because of the way how it's formatted (it has two chars at the beginning of the line "booked" for +- chars and on the lines where only addition happens you'll have + and whitespace) in combination with tabs usage in Go.
