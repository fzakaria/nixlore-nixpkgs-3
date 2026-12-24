From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] deemix: init at 5.0.2
Date: Thu, 24 Dec 2026 12:56:24 +0000
Message-ID: <606903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606903
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224125624.TB26KLLwTsFKkEmHbD-x5IYJpQZ5BbHdbmn_tgbrOYM@z>

Adds [deemix](https://github.com/bambanah/deemix) 5.0.2, the Deezer downloader web UI and CLI, built from source with pnpm.

The top-level package is named `deemix`; the unrelated `python3Packages.deemix` remains under the Python package set. The derivation packages the `deemix-webui@5.0.2` tag revision and provides `deemix-webui` and `deemix-cli` wrappers.

## Things done

- [x] Built on `x86_64-linux`.

AI assistance: the derivation was drafted with `pi`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606903
base-commit: fd174b72b83995b48278c012946dc9cf85ff2211
