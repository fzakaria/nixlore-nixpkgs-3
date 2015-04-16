From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update IPython to 3.1.0
Date: Thu, 16 Apr 2015 06:52:39 +0000
Message-ID: <7380.c93658943@nixpkgs.nixlore.dev>
In-Reply-To: <7380@nixpkgs.nixlore.dev>
References: <7380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7380#issuecomment-93658943
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I just meant to upgrade IPython, but its notebook didn't work without the new versions of pyzmq and tornado(and a new dependency, jsonschema). Should I still split this into three?
