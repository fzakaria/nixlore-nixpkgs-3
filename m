From: "rummik" <rummik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix converting vam.pluginDictionaries to VimL
Date: Thu, 19 Mar 2020 12:17:38 +0000
Message-ID: <74846.c601146502@nixpkgs.nixlore.dev>
In-Reply-To: <74846@nixpkgs.nixlore.dev>
References: <74846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74846#issuecomment-601146502
X-GitHub-Login: rummik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau Sorry for the delay in reply.  The code that handles serialization to VimL wasn't touched in #78385, so I still have been using this in order to have `exec` and `filename_regex` passed to VAM
