From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.thunderbird: init
Date: Tue, 15 Dec 2026 02:28:21 +0000
Message-ID: <596874.c7721158435@nixpkgs.nixlore.dev>
In-Reply-To: <596874@nixpkgs.nixlore.dev>
References: <596874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596874#issuecomment-7721158435
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I do try to start it, too. But 1) I don't have aarch64-linux; 2) it's always a question of whether your environment is clean enough to (solely) rely on it. Right now test-driver is x11, I am about to send wayland support for it, which will allow us to run multiple backends.

I will wire it to the package and add maintainers (through the package maintainers, not explicitly).
