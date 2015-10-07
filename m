From: "travisbhartwell" <travisbhartwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mumble cannot find CELT codec
Date: Wed, 07 Oct 2015 18:33:48 +0000
Message-ID: <10275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10275
X-GitHub-Login: travisbhartwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running NixOS unstable and installed the latest Mumble package into my user environment using `nix-env -i mumble`.  But when I tried to connect to my employer's Mumble server, I could not receive any audio from other users, and in the status window on the left-hand side of the Mumble window, it complained about not being able to find the CELT codec.  I notice the latest commit was switching to use the external `celt` library.

I installed Mumble from commit fc7c18a99221385060cdc0a3ba7c1d7a3dc62e55, the commit previous to the latest change, and the issue went away and I am able to hear the other users and no warning shows up about a missing codec.

cc @viric @geerds (both listed as maintainers on Mumble)
cc @abbradar (author of the commit that introduced the change)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10275
