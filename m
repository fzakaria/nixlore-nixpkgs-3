From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport crashes on start with new Darwin stdenv
Date: Thu, 16 May 2019 16:07:11 +0000
Message-ID: <61596.c493131251@nixpkgs.nixlore.dev>
In-Reply-To: <61596@nixpkgs.nixlore.dev>
References: <61596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61596#issuecomment-493131251
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce on current "master". "open result/Applications/Emacs.app" won't start anything, but I don't get a crash report, nothing appears in ~/Library/Logs/DiagnosticReports/.

*edit:* got my crash report a bit later, it's the same stacktrace as reported
