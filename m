From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: expand response files
Date: Mon, 31 Oct 2016 04:14:00 +0000
Message-ID: <19998.c257210682@nixpkgs.nixlore.dev>
In-Reply-To: <19998@nixpkgs.nixlore.dev>
References: <19998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19998#issuecomment-257210682
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on staging, and fixed the problem shown in the bison test.

gcc interprets arguments starting with @ as a response file only if the file exists, and otherwise treats them as regular arguments.
