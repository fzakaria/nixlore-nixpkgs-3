From: "tobiasdiez" <tobiasdiez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: JabRef 5
Date: Tue, 12 May 2020 07:30:31 +0000
Message-ID: <86331.c627166185@nixpkgs.nixlore.dev>
In-Reply-To: <86331@nixpkgs.nixlore.dev>
References: <86331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86331#issuecomment-627166185
X-GitHub-Login: tobiasdiez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The JabRef team will not and cannot provide `jar` files anymore since this is no longer a supported distribution form in recent Java versions. Instead, we use jlink + jpackpage to package JabRef in form that includes all of the runtime dependencies (including the jre). We now also provide a deb package, so maybe this can be easily reused for nix as well. 

(The linked issue concern a bug in our development workflow where unnecessary files are included in the build version, but this shouldn't be of any concern for further distribution for nix.)
