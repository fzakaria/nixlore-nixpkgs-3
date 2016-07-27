From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: init at 2016-07-26
Date: Wed, 27 Jul 2016 21:59:43 +0000
Message-ID: <17313.c235734778@nixpkgs.nixlore.dev>
In-Reply-To: <17313@nixpkgs.nixlore.dev>
References: <17313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17313#issuecomment-235734778
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
clang++ -L/usr/local/opt/ncurses/lib -pedantic -std=gnu++11 -g -Wall -Wno-reorder -Wno-sign-compare -Wno-address .ranked_match.debug.o .parameters_parser.debug.o .highlighters.debug.o .keys.debug.o .json_ui.debug.o .context.debug.o .display_buffer.debug.o .env_vars.debug.o .keymap_manager.debug.o .selection.debug.o .buffer.debug.o .memory.debug.o .window.debug.o .shell_manager.debug.o .command_manager.debug.o .client.debug.o .completion.debug.o .file.debug.o .exception.debug.o .event_manager.debug.o .input_handler.debug.o .regex.debug.o .normal.debug.o .backtrace.debug.o .ncurses_ui.debug.o .commands.debug.o .word_db.debug.o .client_manager.debug.o .remote.debug.o .assert.debug.o .face_registry.debug.o .color.debug.o .insert_completer.debug.o .hash.debug.o .main.debug.o .shared_string.debug.o .buffer_utils.debug.o .option_manager.debug.o .register_manager.debug.o .unit_tests.debug.o .buffer_manager.debug.o .string.debug.o .alias_registry.debug.o .selectors.debug.o .hook_manager.debug.o .highlighter_group.debug.o .line_modification.debug.o -lncurses -lboost_regex-mt -o kak
ld: library not found for -lboost_regex-mt
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
```

Is boost_regex-mt provided by "boost"?
