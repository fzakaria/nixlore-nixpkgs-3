From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unrpa: init at 2.3.0
Date: Tue, 12 May 2020 22:50:47 +0000
Message-ID: <87677.c627641174@nixpkgs.nixlore.dev>
In-Reply-To: <87677@nixpkgs.nixlore.dev>
References: <87677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87677#issuecomment-627641174
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As using it as a library is a supported usecase, should `toPythonApplication` not be used instead? This is similar to youtube-dl (where usage as an application is much more common), which is the example for `toPythonApplication`.
