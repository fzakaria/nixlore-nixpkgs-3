From: "lucasbclarke" <lucasbclarke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mousam: package broken
Date: Sat, 26 Dec 2026 19:26:16 +0000
Message-ID: <606118.c8101349620@nixpkgs.nixlore.dev>
In-Reply-To: <606118@nixpkgs.nixlore.dev>
References: <606118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606118#issuecomment-8101349620
X-GitHub-Login: lucasbclarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think you should open an issue in the Mousam repository, as it seems the problem is with the underlying application rather than the nixpkg.

When you open the issue, I'd include your NixOS version and installation method as you did here, but also your desktop environment and display server, and the fact that the buttons remain non-functional even after resetting the preferences and setting `GSETTINGS_SCHEMA_DIR`.

I think you should also include screenshots of the missing icons and any relevant terminal output, even if no errors are produced.
