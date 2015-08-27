From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does substituteAll substitute only lowercase variables?
Date: Thu, 27 Aug 2015 17:56:36 +0000
Message-ID: <9482.c135506921@nixpkgs.nixlore.dev>
In-Reply-To: <9482@nixpkgs.nixlore.dev>
References: <9482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9482#issuecomment-135506921
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue tracker is not really the place for asking questions.

In any case, I think it was to prevent accidentally substituting "regular" environment variables like `$PATH`, since they almost always start with an uppercase letter.
