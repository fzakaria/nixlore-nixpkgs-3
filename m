From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: Allow keys to be generated
Date: Sun, 30 Oct 2016 22:56:35 +0000
Message-ID: <19986.c257186298@nixpkgs.nixlore.dev>
In-Reply-To: <19986@nixpkgs.nixlore.dev>
References: <19986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19986#issuecomment-257186298
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee I'm not sure what you mean?  This change should be completely transparent for existing users of `services.matrix-synapse`.  It only makes a difference for new users who are not using an existing cert / key, because the `preStart` script now works as intended.
