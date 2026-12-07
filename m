From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flask patch reversion causing breakage in development mode
Date: Mon, 07 Dec 2026 23:21:31 +0000
Message-ID: <72345.c7499320196@nixpkgs.nixlore.dev>
In-Reply-To: <72345@nixpkgs.nixlore.dev>
References: <72345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72345#issuecomment-7499320196
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on current master (Flask 3.1.3, Werkzeug 3.1.9, Python 3.14): both `flask --app app run --debug` and a buildPythonApplication script with app.run(debug=True) start and the reloader restarts correctly on file changes.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
