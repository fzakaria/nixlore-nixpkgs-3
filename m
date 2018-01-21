From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: symlink all programs that do not need wrapping
Date: Sun, 21 Jan 2018 16:21:48 +0000
Message-ID: <33110.c359260224@nixpkgs.nixlore.dev>
In-Reply-To: <33110@nixpkgs.nixlore.dev>
References: <33110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33110#issuecomment-359260224
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch. It was indeed not needed, but I do want to take the exlanded listof programs to make env vars in bintool-wrapper's setup hook.
