From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m32edit and x32edit: init at 3.2
Date: Thu, 24 May 2018 19:54:01 +0000
Message-ID: <40666.c391838692@nixpkgs.nixlore.dev>
In-Reply-To: <40666@nixpkgs.nixlore.dev>
References: <40666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40666#issuecomment-391838692
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think you could create files `audio/behringer/x32-edit.nix` and `audio/behringer/m32-edit.nix` that call a function defined in `audio/behringer/generic.nix`. You could get inspiration from the cassandra package (several cassandra versions share common code).
