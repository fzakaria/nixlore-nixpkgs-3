From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohomeconnect: 0.43.0 -> 0.45.11
Date: Fri, 01 Jan 2027 16:19:26 +0000
Message-ID: <610192.c8285376613@nixpkgs.nixlore.dev>
In-Reply-To: <610192@nixpkgs.nixlore.dev>
References: <610192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610192#issuecomment-8285376613
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 610192`
Commit: `5d06cb0abf1653f42a96ef3e21e5befbc8a4a3e9`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.home_connect

  ✅ 1 package built:

- python314Packages.aiohomeconnect

---

tests.home-assistant-components.home_connect
<pre>FAILED tests/components/home_connect/test_services.py::test_start_selected_program[None-0-non_writable_options1-None-additional_service_data3-Dishwasher] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/home_connect/test_services.py::test_start_selected_program[None-0-non_writable_options1-options_already_set1-additional_service_data0-Dishwasher] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/home_connect/test_services.py::test_start_selected_program[None-0-non_writable_options1-options_already_set1-additional_service_data1-Dishwasher] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/home_connect/test_services.py::test_start_selected_program[None-0-non_writable_options1-options_already_set1-additional_service_data2-Dishwasher] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/home_connect/test_services.py::test_start_selected_program[None-0-non_writable_options1-options_already_set1-additional_service_data3-Dishwasher] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/home_connect/test_services.py::test_start_selected_program[get_active_program_side_effect1-1-None-None-additional_service_data1-Dishwasher] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/home_connect/test_services.py::test_start_selected_program[get_active_program_side_effect1-1-None-None-additional_service_data2-Dishwasher] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/home_connect/test_services.py::test_start_selected_program[get_active_program_side_effect1-1-None-None-additional_service_data3-Dishwasher] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/home_connect/test_services.py::test_start_selected_program[get_active_program_side_effect1-1-None-options_already_set1-additional_service_data0-Dishwasher] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/home_connect/test_services.py::test_start_selected_program[get_active_program_side_effect1-1-None-options_already_set1-additional_service_data1-Dishwasher] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/home_connect/test_services.py::test_start_selected_program[get_active_program_side_effect1-1-None-options_already_set1-additional_service_data2-Dishwasher] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/home_connect/test_services.py::test_start_selected_program[get_active_program_side_effect1-1-None-options_already_set1-additional_service_data3-Dishwasher] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/home_connect/test_services.py::test_start_selected_program[get_active_program_side_effect1-1-non_writable_options1-None-additional_service_data1-Dishwasher] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/home_connect/test_services.py::test_start_selected_program[get_active_program_side_effect1-1-non_writable_options1-None-additional_service_data2-Dishwasher] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/home_connect/test_services.py::test_start_selected_program[get_active_program_side_effect1-1-non_writable_options1-None-additional_service_data3-Dishwasher] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/home_connect/test_services.py::test_start_selected_program[get_active_program_side_effect1-1-non_writable_options1-options_already_set1-additional_service_data0-Dishwasher] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/home_connect/test_services.py::test_start_selected_program[get_active_program_side_effect1-1-non_writable_options1-options_already_set1-additional_service_data1-Dishwasher] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/home_connect/test_services.py::test_start_selected_program[get_active_program_side_effect1-1-non_writable_options1-options_already_set1-additional_service_data2-Dishwasher] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/home_connect/test_services.py::test_start_selected_program[get_active_program_side_effect1-1-non_writable_options1-options_already_set1-additional_service_data3-Dishwasher] - AssertionError: assert [+ received] == [- snapshot]
=========== 32 failed, 403 passed, 439 warnings in 150.84s (0:02:30) ===========</pre>
