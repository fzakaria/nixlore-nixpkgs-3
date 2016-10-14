From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchdata and fetchmulti
Date: Fri, 14 Oct 2016 12:12:14 +0000
Message-ID: <19540.c253783200@nixpkgs.nixlore.dev>
In-Reply-To: <19540@nixpkgs.nixlore.dev>
References: <19540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19540#issuecomment-253783200
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The name `fetchmulti` implies that it fetches multiple files. But if I understand it correctly, it fetches just one file from a selection. So it should be something like `fetchOneOf`.
