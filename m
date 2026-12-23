From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_docs:_normalise_=E2=80=94_fix_bare_URLs_with_?= =?utf-8?q?link_text_or_mark_up?=
Date: Wed, 23 Dec 2026 14:32:40 +0000
Message-ID: <606438.r6481136520@nixpkgs.nixlore.dev>
In-Reply-To: <606438@nixpkgs.nixlore.dev>
References: <606438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606438#pullrequestreview-6481136520
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223143240.OvLrhZnoa-G9eTm5zElxW1uGOCQ_pOL69M30Z7m1fU8@z>

Thanks for contributing to the documentation.

Follow the [documentation style guide](https://github.com/NixOS/nixpkgs/blob/master/doc/styleguide.md), especially:

- Show, don’t tell. Start with a minimal working example. Explain after the code.
- Avoid meta-commentary. Don’t write "This section explains how to…".
- Use present tense, imperative mood, and active voice. For example: "Run the command," not "The user should run the following command."
- Avoid vague references like "this" when the referent is unclear. Write "This command creates a folder," not "This will create a folder."
- Be direct. Avoid "should", "might", "typically", and "usually".
- Cut filler words like "simply", "just", "easily", and "basically". Use "to" instead of "in order to".

For larger changes, such as adding or removing whole sections, ask the NixOS documentation team for review.
