From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patchShebangs does not support multiple arguments
Date: Fri, 15 Mar 2019 13:56:10 +0000
Message-ID: <57695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57695
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been burned by this several times; and I am not alone: https://github.com/NixOS/nixpkgs/pull/57027#issue-259150993.

When calling `patchShebangs` with multiple arguments, we should either patch all of them or print an error. Ignoring arguments silently should be a crime.

cc @hedning

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57695
