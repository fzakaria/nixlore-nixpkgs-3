From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add options for build idris package
Date: Wed, 31 Jul 2019 22:31:05 +0000
Message-ID: <65666.c517046836@nixpkgs.nixlore.dev>
In-Reply-To: <65666@nixpkgs.nixlore.dev>
References: <65666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65666#issuecomment-517046836
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be better (though less convenient) to pass options as a list of strings instead of a string directly, such that users don't need to worry about proper escaping (can be done in the code with `lib.escapeShellArgs`).
