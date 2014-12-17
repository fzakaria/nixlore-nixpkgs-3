From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Wed, 17 Dec 2014 06:32:38 +0000
Message-ID: <5246.c67282653@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-67282653
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understood, there is a decision to make, whether SAL tries to express as little as definitely necessary or as much as can be specified in a portable way (so the service config generator can make its own decision about what information to use — without needing any more data in the simple cases).
