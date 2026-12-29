From: "realhackcraft" <realhackcraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: but
Date: Tue, 29 Dec 2026 01:51:05 +0000
Message-ID: <608766.c8170952237@nixpkgs.nixlore.dev>
In-Reply-To: <608766@nixpkgs.nixlore.dev>
References: <608766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608766#issuecomment-8170952237
X-GitHub-Login: realhackcraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skipping those tests still made the build fail, with these new test failures:

```
    > failures:
       >     command::alias::alias_of_known_subcommand_is_not_expanded
       >     command::alias::can_invoke_alias
       >     command::alias::can_invoke_alias_that_shadows_external_command
       >     command::alias::can_invoke_alias_with_root_flags
       >     command::alias::can_invoke_alias_with_root_flags_with_args
       >     command::branch::list::list_truncates_results_if_they_exceed_default_limit
       >     command::branch::list::single_branch_mode_lists_checked_out_branch_only_as_applied
       >     command::commit::can_repeat_message
       >     command::commit::message_from_file
       >     command::commit::message_from_stdin
       >     command::squash::squash_whole_branch_with_message_from_stdin
       >     command::status::stacked_worktree_lanes
       >     command::status::worktree_lanes
```
