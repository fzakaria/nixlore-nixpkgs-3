From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jtc
Date: Wed, 09 Oct 2019 19:17:01 +0000
Message-ID: <70878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70878
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
A CLI tool to extract, manipulate and transform source JSON.

`jtc` offers a powerful way to select one or multiple elements from a source JSON and apply various actions on the selected elements at once (wrap selected elements into a new JSON, filter in/out, update elements, insert new elements, remove, copy, move, compare, transform and swap around).

Utility ideology:
    - `jq` is a stateful processor with own DSL, variables, operations, control flow logic, IO system, etc., etc.
    - `jtc` is a Unix utility confining its functionality to operation types with its data model only (as per Unix ideology). `jtc` performs one operation at a time and if successive operations required, then CLI to be daisy-chained over the pipe symbol `|`.


**Metadata**

* homepage URL: https://github.com/ldn-softdev/jtc
* source URL: https://github.com/ldn-softdev/jtc
* license: MIT
* platforms: Unix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70878
