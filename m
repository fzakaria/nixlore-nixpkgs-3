From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: Allow keys to be generated
Date: Sun, 30 Oct 2016 08:44:42 +0000
Message-ID: <19986.c257139157@nixpkgs.nixlore.dev>
In-Reply-To: <19986@nixpkgs.nixlore.dev>
References: <19986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19986#issuecomment-257139157
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To which extent is this change transparent to NixOS users? Having a brief look at it it seems that existing NixOS configurations should continue to function as-is, but maybe you can confirm? If there are any user-visible changes then I think this PR should include a release note.
