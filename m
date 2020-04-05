From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: rebuild does not change adminpass
Date: Sun, 05 Apr 2020 12:38:14 +0000
Message-ID: <84256.c609409976@nixpkgs.nixlore.dev>
In-Reply-To: <84256@nixpkgs.nixlore.dev>
References: <84256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84256#issuecomment-609409976
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @Ma27, and as much as I dislike `initial*` options aren't we just begging for something to go horribly wrong by messing with the admin password every single time the service starts?
