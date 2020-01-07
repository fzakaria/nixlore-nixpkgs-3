From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipenv can't install anything
Date: Tue, 07 Jan 2020 17:32:52 +0000
Message-ID: <73489.c571690061@nixpkgs.nixlore.dev>
In-Reply-To: <73489@nixpkgs.nixlore.dev>
References: <73489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73489#issuecomment-571690061
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, it's because you're getting a new version of pip in your closure, and pip refers to the new one instead of the one it was built against. Unfortunately pipenv hasn't been updated in over a year
