From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoogle: add nixos service
Date: Wed, 13 Apr 2016 01:53:44 +0000
Message-ID: <14640.c209189100@nixpkgs.nixlore.dev>
In-Reply-To: <14640@nixpkgs.nixlore.dev>
References: <14640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14640#issuecomment-209189100
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm That might be a good proposal. When defining minimal services, the most sane defaults should be applied. Maybe open an issue?
A problem I see is that most services don’t have integration tests, so we’d need to test them manually afterwards …
